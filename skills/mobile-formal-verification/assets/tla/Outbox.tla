------------------------------ MODULE Outbox ------------------------------
EXTENDS Naturals

CONSTANTS RequestIds, Deduplicate
VARIABLES stage, commits

vars == <<stage, commits>>

Init ==
    /\ stage = [id \in RequestIds |-> "queued"]
    /\ commits = [id \in RequestIds |-> 0]

Send(id) ==
    /\ stage[id] = "queued"
    /\ stage' = [stage EXCEPT ![id] = "sent"]
    /\ UNCHANGED commits

RequestLost(id) ==
    /\ stage[id] = "sent"
    /\ stage' = [stage EXCEPT ![id] = "queued"]
    /\ UNCHANGED commits

Accept(id) ==
    /\ stage[id] = "sent"
    /\ commits[id] < 2
    /\ stage' = [stage EXCEPT ![id] = "accepted"]
    /\ commits' = [commits EXCEPT ![id] =
         IF Deduplicate /\ @ > 0 THEN @ ELSE @ + 1]

ReplyLost(id) ==
    /\ stage[id] = "accepted"
    /\ stage' = [stage EXCEPT ![id] = "queued"]
    /\ UNCHANGED commits

Confirm(id) ==
    /\ stage[id] = "accepted"
    /\ stage' = [stage EXCEPT ![id] = "confirmed"]
    /\ UNCHANGED commits

Finished ==
    /\ \A id \in RequestIds : stage[id] = "confirmed"
    /\ UNCHANGED vars

Next ==
    \/ Finished
    \/ \E id \in RequestIds :
        \/ Send(id)
        \/ RequestLost(id)
        \/ Accept(id)
        \/ ReplyLost(id)
        \/ Confirm(id)

Spec == Init /\ [][Next]_vars

TypeOK ==
    /\ stage \in [RequestIds -> {"queued", "sent", "accepted", "confirmed"}]
    /\ commits \in [RequestIds -> 0..2]

AtMostOneCommit == \A id \in RequestIds : commits[id] <= 1
=============================================================================
