:-module(mage_initialization,[init_state_vector/1
                             ]).

:-use_module(src(state_vector)).
:-use_module(output(vector_access_mage)).

/** <module> State Vector and terms initialization predicates for MAGE.

*/


%!      init_state_vector(-Initialised) is det.
%
%       Initialisation predicate for M:tG state vector.
%
%       Initialised is a state vector initialised according to the needs
%       of a starting M:tG game.  The contents will depend on what's
%       currently in the state vector specification.
%
%       Example queries:
%       ==
%       ?- init_state_vector(_Vs), inspect(game,G,_Vs).
%       G = game([player(playerId(1), playerName(alice)), player(playerId(2), playerName(alice))], standard).
%
%       ?- init_state_vector(_Vs), inspect(turn,T,_Vs).
%       T = turn(count(0), active_player(playerId(1)), current_phase(beginning), current_step(untap)).
%
%       ?- init_state_vector(_Vs), inspect(turn_structure,parts,parts(_Ps),_Vs), inspect(part_of_turn,Id,P,_Ps).
%       Id = partId(0),
%       P = part_of_turn(partId(0), partName(beginning)) ;
%       Id = partId(1),
%       P = part_of_turn(partId(1), partName(untap)) ;
%       Id = partId(2),
%       P = part_of_turn(partId(2), partName(upkeep)) ;
%       Id = partId(3),
%       P = part_of_turn(partId(3), partName(draw)) .
%       % and so on
%       ==
%
init_state_vector(Vs) :-
    vector_initialisation(Is),
    initialised_state_vector(Is, Vs_0)
    ,init_game(Vs_0,Vs_1)
    ,init_turn(Vs_1,Vs_2)
    ,init_turn_structure(Vs_2,Vs)
    % Cuts nondeterminism in accessors.
    ,!.


%!      init_game(+Vector,-Initialised) is det.
%
%       Initialise a game term in a state Vector.
%
init_game(Vs,Vs_):-
        init_players(Ps)
        ,modify(game,game(Ps,standard),Vs,Vs_).


%!      init_players(-Players) is det.
%
%       Initialise the list of Players in a game term.
%
init_players([P1,P2]):-
        maplist(initialised_term(player),[P1_0,P2_0])
        ,modify(player,set,playerId(1),P1_0,P1_1)
        ,modify(player,set,playerName(alice),P1_1,P1)
        ,modify(player,set,playerId(2),P2_0,P2_1)
        ,modify(player,set,playerName(alice),P2_1,P2).


%!      init_turn(+Vector,-Initialised) is det.
%
%       Initialise a turn term in a state Vector.
%
init_turn(Vs0,Vs):-
        once(initialised_term(turn,T))
        ,inspect(game,players,[P1,_P2],Vs0)
        ,inspect(player,playerId,Id,P1)
        ,modify(turn,T,Vs0,Vs1)
        ,modify(turn,set,active_player(Id),Vs1,Vs).


%!      init_turn_structure(+Vector,-Initialised) is det.
%
%       Initialise a turn_structure list in a turn term.
%
init_turn_structure(Vs0,Vs):-
        initialised_term(turn_structure,S)
        ,init_parts_of_turn(Ps)
        ,modify(turn_structure,S,Vs0,Vs1)
        ,modify(turn_structure,set,parts(Ps),Vs1,Vs).


%!      turn_parts(?Part) is semidet.
%
%       Complete ordering of phases and steps in a turn.
%
turn_parts(beginning).
turn_parts(untap).
turn_parts(upkeep).
turn_parts(draw).
turn_parts(precombat_main).
turn_parts(combat).
turn_parts(declare_attackers).
turn_parts(declare_blockers).
turn_parts(first_strike_damage).
turn_parts(combat_damage).
turn_parts(end_combat).
turn_parts(postcombat_main).
turn_parts(ending).
turn_parts(end_step).
turn_parts(cleanup).


%!      init_parts_of_turn(-Parts) is det.
%
%       Initialise a list of parts of term in a turn_structure term.
%
init_parts_of_turn(Ts):-
        I = i(0)
        ,findall(T
               ,(turn_parts(P)
                ,arg(1,I,K)
                ,initialised_term(part_of_turn,T0)
                ,modify(part_of_turn,set,partId(K),T0,T1)
                ,modify(part_of_turn,set,partName(P),T1,T)
                ,succ(K,J)
                ,nb_setarg(1,I,J)
                )
               ,Ts).
