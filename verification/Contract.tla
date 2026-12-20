---- MODULE Contract ----
\* sync: cd366b6145ce49e9225f9196b4227a73cc022660
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@cd366b6
\* anchor accepted: verification/model.k:5@cd366b6
\* anchor post: verification/model.k:5@cd366b6
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,2,3,4,5,6,7,8,9,10,11,12}
Observed == {1,2,3,4,5,6,7,8,9,10,11,12}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@cd366b6
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
