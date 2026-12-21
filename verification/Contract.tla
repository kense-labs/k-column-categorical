---- MODULE Contract ----
\* sync: 0e700d7b507051e922c0f300065640ba3b6d0122
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@0e700d7
\* anchor accepted: verification/model.k:5@0e700d7
\* anchor post: verification/model.k:5@0e700d7
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,10,11,12,13,14,16,18,19,20,21,22,23,24,25,26,27}
Observed == {1,10,11,12,13,14,16,18,19,20,21,22,23,24,25,26,27}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@0e700d7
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
