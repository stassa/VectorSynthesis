:-module(mage_spec, [state_vector_term/2
                    ,state_vector_term_init/2
                    ,stride/2
                    ,fluent/1
                    ,list_budget/2
                    ,list_type/1
                    ]).

%!      fluent(?Name) is det.
%
%       A state-vector term that can be modified.
%
%       Used to select the state-vector terms for which modify/5 clauses
%       will be constructed.
%
%       @tbd: "Fluent" is taken from the Event Calculus where it means a
%       predicate whose terms may change over time.
%
fluent(game).
fluent(turn).
fluent(player).
fluent(turn_structure).
fluent(part_of_turn).


%!      state_vector_term(?Name,?Structure) is semidet.
%
%       The Name and Structure of a state-vector term.
%
%       Name is the atomic nameof a state-vector term, used to
%       initialise and access that term. A state-vector should have a
%       term with a functor of the given Name, and the given Structure,
%       as explained below.
%
%       Structure is a list of key-value pairs Term:Type, where each
%       Term is the name of an argument-term of the named state-vector
%       term (i.e. the term whose name is given in Name), and Type is
%       its type, which must be one of the types known to the system, as
%       defined in type/1.
%
%       Name and Structure are used to initialise the state-vector as a
%       list of terms with the given arguments.
%
state_vector_term(game,[players:list(player),format:string]).
state_vector_term(player,[playerId:id,playerName:name]).
state_vector_term(turn,[count:integer,active_player:id,current_phase:phase,current_step:step]).
state_vector_term(turn_structure,[currentPart:id,parts:list(part_of_turn)]).
state_vector_term(part_of_turn,[partId:id,partName:phase_or_step]).


%!      state_vector_term_init(?Name,?Values) is semidet.
%
%       The Name and initial Values of a state-vector term.
%
%       Name is the atomic nameof a state-vector term, used to
%       initialise and access that term. A state-vector should have a
%       term with a functor of the given Name, and a sructure as
%       specified in the second argument of a state_vector_term/2 atom
%       with the same Name.
%
%       Values is a list of key-value pairs Arg:Val, where each Arg is
%       an argument of the named term, and each Val is the value of that
%       argument. The value of each argument must be of the type
%       specified in the corresponding state_vector_term/2 atom, i.e.
%       the one with the same name as this state_vector_term_init/2
%       atom, otherwise hilarity will ensue.
%
state_vector_term_init(game,[players:[],format:none]).
state_vector_term_init(player,[playerId:1,playerName:none]).
state_vector_term_init(turn,[count:1,active_player:1,current_phase:beginning,current_step:untap]).
state_vector_term_init(turn_structure,[currentPart:0,parts:[]]).



%!      stride(?Type,?Stride) is semidet.
%
%       Stride for modification of terms of a Type.
%
%       Type is the atomic name of one of the types known to the system.
%       Type must be a numeric type (i.e. either integer or float, or
%       one of their subtypes). It must also be modifiable.
%
%       Stride is an increment by which to modify terms of the given
%       Type.
%
stride(integer,1).
%stride(float,1.0).


%:-dynamic list_budget/2, stride/2.

%!      list_budget(?Term,?Budget) is semidet.
%
%       Max cardinality of a compiled access list for the given Term.
%
list_budget(player,2).
list_budget(part_of_turn,14).


%!      list_type(?Term) is semidet.
%
%       Name of a Term only found as an element of a list.
%
%       Term is the name of a state-vector term that can only be found
%       inside a list that is an argument of another state-vector term.
%
list_type(player).
list_type(part_of_turn).
