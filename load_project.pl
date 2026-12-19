:-prolog_load_context(directory, Dir)
,asserta(user:file_search_path(project_root, Dir)).

user:file_search_path(src, project_root(src)).
user:file_search_path(lib, project_root(lib)).
user:file_search_path(data, project_root(data)).
user:file_search_path(output, project_root(output)).

:-doc_browser.

:-use_module(configuration).

:-use_module(project_root(configuration)).
:-use_module(src(state_vector)).
:-use_module(src(state_operations)).
:-use_module(src(printing)).

edit_files:-
	edit(project_root(load_project))
	,edit(project_root(configuration))
	,edit(src(state_operations))
	,edit(src(state_vector))
	,configuration:specification_module(Spec,_)
	,edit(Spec)
	,configuration:types_module(Types,_)
	,edit(Types)
	.
:-edit_files.

%:-load_test_files([]).
%:-run_tests.

% Large data may require a larger stack.
%:- set_prolog_flag(stack_limit, 2_147_483_648).
%:- set_prolog_flag(stack_limit, 4_294_967_296).
%:-set_prolog_flag(stack_limit, 8_589_934_592).
%:-set_prolog_flag(stack_limit, 17_179_869_184).
:-current_prolog_flag(stack_limit, V)
 ,format('Global stack limit ~D~n',[V]).

% Large hypotheses may require large tables particularly for evaluation
% purposes
%:-set_prolog_flag(table_space, 2_147_483_648).
%:-set_prolog_flag(table_space, 4_294_967_296).
%:-set_prolog_flag(table_space, 8_589_934_592).
%:-set_prolog_flag(table_space, 17_179_869_184).
%:-set_prolog_flag(table_space, 34_359_738_368). % 32 GB
%:-set_prolog_flag(table_space, 49_392_123_904). % 46 GB
%:-set_prolog_flag(table_space, 51_539_607_552). % 48 GB
%:-set_prolog_flag(table_space, 53_687_091_200). % 50 GB
:-current_prolog_flag(table_space, V)
 ,format('Table space ~D~n',[V]).
