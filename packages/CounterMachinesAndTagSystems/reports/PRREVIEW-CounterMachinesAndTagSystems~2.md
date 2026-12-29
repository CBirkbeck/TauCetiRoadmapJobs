# Review of CounterMachinesAndTagSystems (pull request #10160 at 63f9df6)
**Verdict:** needs changes

**Summary.** Changes are needed for one reason, and it is not a false theorem: the undecidability of halting for `2`-tag systems and for cyclic tag systems, which the Summary gives as a headline and §§1.1–1.2 state as targets, is still absent from `Suggested.lean` although three forms of it elaborate at the pins, and the module docstring's reason for leaving the cyclic-tag one out does not hold. The other findings of the previous review are repaired, and every statement I could test held (the one-counter horizon on all machines with up to 3 states, `PRIMEGAME` and its route to 400000 steps, the tag and cyclic-tag routes by hand). There are three small corrections and two format notes, none blocking; for a human there remain the sources I could not read and the roadmap's own explicit constant in §0.3.

## R01 (P2) — Halting undecidability for `2`-tag and cyclic tag systems is statable at the pins and is not stated in `Suggested.lean`

The Summary's second headline ends "establishing halting undecidability for both `2`-tag systems and cyclic tag systems", §1.2 gives the exact predicate ("a fixed universal `CyclicTagSystem` `C` whose halting predicate `fun w : List Bool ↦ …` is not computable", and the uniform form over `List (List Bool) × List Bool`), and §1.1 gives the fixed-system form for `2`-tag systems. The Lean file states undecidability only for two-counter machines and FRACTRAN. Its docstring names the *uniform* tag and cyclic-tag statements as waiting for "the flat `Primcodable` program encodings", says nothing of the fixed-system forms, and for cyclic tag systems the reason is not true: the type §1.2 itself names, `List (List Bool) × List Bool`, is already `Primcodable`. An implementer who proves all nine theorems has therefore not been asked for either result.

On a copy of the file these three elaborated with `sorry` as the only warning, with no new definition:

    theorem probe_cyclic_fixed : ∃ C : CyclicTagSystem,
        ¬ ComputablePred fun w : List Bool ↦
          (StateTransition.eval C.step (⟨0, List.length_pos_of_ne_nil C.prods_ne⟩, w)).Dom := sorry
    theorem probe_cyclic_uniform :
        ¬ ComputablePred fun x : List (List Bool) × List Bool ↦
          ∃ h : x.1 ≠ [], (StateTransition.eval (CyclicTagSystem.step ⟨x.1, h⟩)
            (⟨0, List.length_pos_of_ne_nil h⟩, x.2)).Dom := sorry
    theorem probe_tag_fixed : ∃ (A : ℕ) (T : TagSystem (Fin A)), T.del = 2 ∧
        (∀ a, (T.prod a).isSome) ∧
        ¬ ComputablePred fun w : List (Fin A) ↦ (StateTransition.eval T.step w).Dom := sorry

The smallest change: add the fixed-system statement for `2`-tag systems and the fixed-system (or uniform) statement for cyclic tag systems to `Suggested.lean`, in the shape of `exists_minsky2_undecidable`, and reword the docstring so that it lists as not statable only what really lacks a carrier (the uniform `2`-tag statement over production tables, the blank-counter two-counter statement, the one-counter decider).

## C01 — The start value of the fixed-program FRACTRAN undecidability in §2.1 is not the one §0.2 supplies

§2.1 says FRACTRAN halting "remains undecidable even for a single fixed valid `FractranProg` on `2 ^ n`, via §0.2" (line 311). Compiling the universal machine of §0.2 gives a program whose undecidable inputs are `minskyEnc T (q0, 2 ^ n, 0) = p_{q0} · 2 ^ (2 ^ n)`; on the bare input `2 ^ n` that program halts at once, since every denominator it has contains a state prime `≥ 5`. A fixed program that is undecidable on bare powers of `2` exists, but by a different construction (an entry fraction and a machine that clears counter 1 before halting), which §0.2 does not give. Write the start value the route yields, `p_{q0} · 2 ^ (2 ^ n)`, or state the other construction.

## C02 — Yao (1971) is cited twice and is not in the References

The Conventions (line 63) and the second Check of §0.2 (line 139) attribute the impossibility of computing `2 ^ n` on unencoded input to "Barzdin (1963), Yao (1971), and Schroeppel (1972)"; the Summary names only the other two and the References have no entry for Yao. Add the entry, or drop the name in both places.

## C03 — Cook's §2.2 gives the one-hot emulation, not the halting statement placed under his name

§1.2 says "Prove Cook's cyclic tag universality theorem (2004, §2.2, pp. 7–9)" and the docstring of `exists_cyclicTag_simulating_minsky2` calls the compilation from two-counter machines "Cook's cyclic tag universality (2004)". Cook's §2.2 (pp. 7–8) defines cyclic tag systems on `{Y, N}` and shows that the list of `2k` appendants, with symbols coded by a single `Y` among `k` letters, emulates a tag system; it fixes no halting convention, has no hypothesis on words of length 1, states no halting equivalence and does not mention counter machines. Those are this roadmap's formulation (and the hypothesis is needed, as the first Check of §1.2 shows). As was done for Cocke–Minsky in §1.1, say that the construction is Cook's and that the halting convention, the length-1 hypothesis and the equivalence are stated here.

## N01 — §2.2 of Cook 2004 ends on p. 8

The locators "§2.2, pp. 7–9" (line 250) and "§§2.1–2.2, pp. 4–9" (References) run a page too far: §2.3 begins on p. 8, and p. 9 is about glider systems.

## N02 — Two decidability claims carry no locator

The decidability of `1`-tag halting in §1.1 and of one-counter halting in §0.3 ("compare Minsky 1967, Ch. 14") are given with a route and no source that states them. A textbook locator for each would let a reader check that the classical statement is the one meant.

## Questions for the author

- §0.2 cites "Minsky 1961, Theorem Ia–Ib" for two-counter universality. Is Theorem Ib not the one-register form with multiplication and division by constants? If so, only Ia is the statement of §0.2 (and Ib is closer to Layer 2). I could not read the paper.
- §2.1 cites "Conway 1987, §§1–3". Does the chapter number its sections, and does it compile two-counter machines, or register machines with any number of registers? The chapter is paywalled.

## Earlier findings

- R01 of the previous review (undecidability statements absent from the Lean file): partly repaired. `exists_minsky2_undecidable` and `not_computable_fractran_halts` are stated, and §§1.1, 1.2, 2.1 now give predicates; the tag and cyclic-tag statements are still absent (R01 above).
- R02 (two owners of the fuel-indexed semantics): repaired. The Conventions now read "No separate generic step-system combinator layer is introduced", every statement uses Mathlib's `StateTransition.eval` and `EvalsToInTime`, and the open TuringMachines roadmap says the same at its head (its Conventions and Scope).
- C01 (Cocke–Minsky attribution): repaired; §1.1 now says "originally by emulating two-symbol Turing machines" and calls its statement a "direct two-counter compilation variant".
- C02 (`StateTransition.eval` not cited): repaired; it is the semantics and is in the supplier contracts.
- C03 (GeneralizedCollatzMaps): repaired; "a planned roadmap on generalized Collatz maps".
- C04 (divergence clause): repaired; the clause left the theorem and is the third Check of §2.1.
- N01 (undeclared names in code font): repaired. N02 (locator for `1`-tag decidability): the criterion now speaks of letters of the starting word; still no locator (N02 above).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions: halting via `StateTransition` | `halt` program; `inc1 0` loop; `k = 0, 1` | `EvalsToInTime … none 1` holds for `halt`; iterate never `none` on the loop; `steps ≤ k` form equals `iterate^[k] = none` since `none` absorbs | true | none |
| 0.1 Checks | 1-state `halt`, 1-state `inc1 0` | halts with 1 step; never `none` | true | none |
| 0.2 `exists_minsky2_simulating_minskyK` | `k = 0`, `S = 0`, halting at start | product `1`; vacuous; `(embed q, ∏, 0)` must itself reach a halt with the same product | consistent; README = Lean | none |
| 0.2 `exists_minsky2_simulating_partrec` | identity code; divergent code; README vs Lean | `2^n ↦ (2^n, 0)`; no halt; output clause `(q', 2^y, 0) ∈ eval` | consistent | none |
| 0.2 `exists_minsky2_undecidable` | universal code `n ↦ eval (unpair n).1 (unpair n).2` | halting set equals a non-computable set by `ComputablePred.halting_problem`; `simp` makes no progress | true, not padding | none |
| 0.2 unencoded-input remark | trajectories with all axis crossings large; with one small crossing | linear on `n₀ + Mℕ` in the first case; bounded on an infinite set in the second; both contradict `f(n)/n → ∞` | holds | C02 |
| 0.3 `minsky1_halting_decidable` | all machines `S ≤ 3`, all starts, `c ≤ 6`, run to 12× horizon; 30000 random each `S = 4, 5` | violations 0; worst halting step count vs horizon: `S=2,c=6`: 8 vs 37; `S=3,c=6`: 10 vs 79; `S=4,c=9`: 32 vs 157; `S=5,c=9`: 36 vs 256 | true on all tested; `simp` does not close it | none |
| 0.3 segment count and Checks | sum of segments; `S=1` `decJump 0 0`; `S=2` `decJump 1 0`, `halt` | `cS+S³+2S²+S+1 ≤` horizon; horizon `c+7`, loop at `(0,0)`; halts at step `c+2`, horizon `2c+25` | true | none |
| 1.1 `exists_twoTag_simulating_minsky2` route | `inc1`; `decJump1` with `c₁>0`, `c₁=0`; `decJump2` with `c₂>0`, `c₂=0`; halt drain; `S = 0` | Pass-1 length `2+2^{c_i}+2·2^{c_{3−i}}`; odd case eats `P⁰` then `Z`; results `HH(AA)^{2^{c₁'}}(BB)^{2^{c₂'}}`; drain lengths even, no length-1 word | sound; clause 2 holds vacuously on this route | none |
| 1.1 `1`-tag criterion and Checks | queue as breadth-first forest; `L = 0, 1, 2, 3` | halts iff a `none` letter is reachable or the forest is finite; steps `1, 1, 2, 3` | true | N02 |
| 1.2 definition and simulation | `A = 1` non-erasing singleton; length ≥ 2; erasing singleton | cycle `(0,[true]) → (1,[true,true]) → (0,[true])`; `2A` steps to phase 0; `[]` at step `A`, `none` at `A+1` | true; hypothesis needed | C03 |
| 1.2 undecidability | fixed and uniform forms written in Lean | all three probes elaborate, `sorry` only | statable, absent | R01 |
| 2.1 `fractranStep`, compiler, lockstep | `q = 0` denominator; `inc1`; `decJump1` with `c₁ = 0` and `> 0`; `halt`; bare `2^n` | only state `q`'s fractions divide `p_q 2^a 3^b`; first fraction fires iff `a > 0`; none on `halt`; bare `2^n` halts at once | lockstep holds | C01 |
| 2.1 `not_computable_fractran_halts` | invalid programs in the domain | reduction lands in valid programs; `simp` makes no progress | true | none |
| 2.1 `primegame_generates_primes` and route | 400000 steps from 2; `n = 0, 1` | powers of 2 at steps 19, 69, 280, 707, 2363, 3876, 8068, 11319, 19201, 36866: exponents 2…29, 18 hits, all prime; `1` never reached; `2` never revisited; trials at `5^n 7^b 11` for `b = n−1 … g_n`; exits `17·2^n 7^{g_n−1}` | true as far as computed | none |
| 2.1 Checks | `[(3,2)]` on `2^3·3^2`; steps 19 and 69 | `decide`: 3 steps give `3^5`, step 4 gives `none`; `2 ↦ 4` at 19, `8` at 69 | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (none) | no `*Needs:*` line cites another roadmap | | | Mathlib and own sections only |

- Downstream use: undecidability of cyclic-tag halting, 4 clauses: system and step → §1.2 `CyclicTagSystem`, `CyclicTagSystem.step`; halting → Mathlib `StateTransition.eval`; non-computability → Mathlib `ComputablePred` with `Primcodable (List Bool)`; reduction → §§0.2, 1.1, 1.2; statement absent from the Lean file (R01).
- Downstream use: undecidability of FRACTRAN halting, 3 clauses: programs and step → §2.1 `FractranProg`, `fractranStep`; halting → `StateTransition.eval`; non-computability over `FractranProg × ℕ` → `ComputablePred`; stated as `not_computable_fractran_halts`.
- Source locators checked against the text: 3 in Cook 2004 (§2.1 pp. 4–7; §2.2 pp. 7–8, not 7–9; note [12] p. 39), read in the publisher's copy.
- Library declarations opened at the pin: `StateTransition.eval`, `Reaches`, `mem_eval`, `EvalsTo`, `EvalsToInTime` (`Mathlib/Computability/StateTransition.lean`); `ComputablePred` (`Mathlib/Computability/RE.lean`); `ComputablePred.halting_problem` (`Halting.lean`); `Nat.Partrec.Code.id` (`PartrecCode.lean`); `Nat.exists_infinite_primes`; all 12 files of the supplier contracts exist. No counter machine, tag system or FRACTRAN in Mathlib or Tau Ceti.
- Cross-roadmap names resolved: TuringMachines (open; hands counter machines, tag systems and FRACTRAN to this roadmap and uses `StateTransition` too), ComputabilityTheory and LogicAndDefinabilityInNumberTheory (main). The description agrees with the head (9 theorems, 33 declarations, no roadmap supplier); nothing outside the folder changes.
- Automatic checks: `depcheck: 160 roadmaps, 1129 edges, 0 problem(s)`; `sections: 0 finding(s)`; the targeted build and the supplier-gap check passed; no check failed.
- Elaboration: the file and the probes elaborate with `sorry` as the only warning; one-tactic probes (`simp`) close none of the three theorems tried; the 33 elaborated signatures agree with the README, no binder lost.
- Overlap check: read TuringMachines, ComputabilityTheory, DegreeTheory, HigherRecursionTheory; nothing shared (generic execution is Mathlib's in both this roadmap and TuringMachines).
- Filed text: none found.

Source independence: 6 passages compared with 1 source (Cook 2004: the definition, the simulation statement and both Checks of §1.2, the Summary sentence, the Lean docstring), none shared; largest share Minsky 1961/1967, 6 of about 22 citing lines, text and contents not readable; the layers (counter machines, tag systems, FRACTRAN) follow no single cited source, and their order is forced by §0.2 → §1.1 → §1.2 and §0.2 → §2.1.

Research link: Layer 0 is Minsky's two-counter universality (Minsky 1961); Layer 1 is the `2`-tag universality of Cocke–Minsky 1964 and the cyclic tag systems Cook 2004 uses for Rule 110; Layer 2 is Conway 1987. Rests on the README's references and on Cook 2004 §2 as read.

Scope: mainstream mathematics — computability theory (logic). Minsky, Ann. of Math. 74 (1961), Cocke–Minsky, J. ACM 11 (1964), Conway, Springer (1987): DOIs resolve to JSTOR, ACM, Springer; Cook, Complex Systems 15 (2004) 1–40, read in the publisher's copy. No cited author matches the pull request's author. Lowest rung sits on Mathlib's `Nat.Partrec.Code`.

## Filed text

Filed text: none found.

## Not verifiable

- Minsky 1961 (JSTOR only) and Minsky 1967 (no legal copy found): the locators of §§0.2, 0.3 and "§14.6" were not checked against the text; §14.6 is confirmed only through Cook 2004, note [12].
- Cocke–Minsky 1964: the ACM page refused the request; known here through Cook 2004 §2.1 and note [12].
- Conway 1987 (Springer, paywalled) and Conway 1972: the locators of §2.1 were not checked; the statements were checked by computation.
- Barzdin 1963, Yao 1971 and Schroeppel 1972: the MIT repository page for the memo gives its title and abstract and refused the file; the general `f(n)/n → ∞` form was checked by my own argument only.

## Source issues

- none

## For the human reviewers

- Not tested: the source cited most, Minsky 1961/1967 (6 of about 22 citing lines), could not be read, so wording and arrangement were compared only with Cook 2004.
- Scope: the horizon `c₀ S + S³ + 3 S² + 2 S + 1` of §0.3 and the three-pass tag encoding of §1.1 are the roadmap's own; README lines 148–150 and 192 say so. The classical results they prove are refereed; these forms are not.
