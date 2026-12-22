:-module(configuration, [primitives_file/1
                        ,specification_module/2
                        ,state_vector_terms/1
                        ,term_arguments/1
                        ,types_module/2
                        ]).

/** <module> Project configuration options.

*/

%:-dynamic list_budget/2, stride/2.


%!      primitives_file(?Path) is semidet.
%
%       Path to the output file of generated primitive state operations.
%
%       The name of the output file, without extension, is also used as
%       the module name for the vector access module.
%
%primitives_file(output('vector_access.pl')).
primitives_file(output('vector_access_mage.pl')).


%!      specification_module(?Path,?Module) is semidet.
%
%       Path and Module name of the state vector specification file.
%
%specification_module(data(specification), specification).
specification_module(data(mage_spec), mage_spec).


%!      state_vector_terms(?Names) is semidet.
%
%       Names of terms to include in a state vector.
%
%       Used to select state_vector_term/1 clauses to generate primitive
%       state operations for.
%
state_vector_terms_([plan
                   %,goal
                   %,map_area
                   ,scan_area
                   ,position
                   %,scan_params
                   %,observations
                   %,grouped_observations
                   %,group
                   %,contact
                   ,action
                   %,obstacles
                   %,objects
                   %,obstacle
                   ]).
state_vector_terms([turn
                   ,game
                   ,player
                   ,turn_structure
                   ,part_of_turn
                   ]).


%!      term_arguments(?Form) is semidet.
%
%       Whether to mark arguments of terms by their names.
%
%       This predicate controls the form of arguments of state-vector
%       terms, as constructed by initialised_terms/2.
%
%       Form must be one of: terms, constants.
%
%       If Form is 'terms', arguments of state-vector terms are
%       themselves compound Prolog terms where the functor name is the
%       name of the argument and the single argument is a value of the
%       appropriate type, as defined in the current specification of
%       state-vector terms.
%
%       If Bool is 'constants', then arguments of state-vector terms are
%       values of the type defined in the specification.
%
%       Examples:
%       ==
%       % term_arguments(terms)
%
%       ?- initialised_terms([x_min:length,x_max:length,y_min:length,y_max:length],I).
%       I = [x_min(0), x_max(0), y_min(0), y_max(0)].
%
%       % named_argument(constants)
%       ?- initialised_terms([x_min:length,x_max:length,y_min:length,y_max:length],I).
%       I = [0, 0, 0, 0].
%       ==
%
%       The trade-off between the two Forms is that 'constant' form
%       makes manipulation (e.g. by modify/5 operations) simpler, while
%       'term' makes debugging easier.
%
%term_arguments(terms).
term_arguments(constants).


%!      types_module(?Path,?Module) is semidet.
%
%       Path and Module name of the file of type definitions.
%
%types_module(data(types), types).
types_module(data(mage_types), mage_types).

