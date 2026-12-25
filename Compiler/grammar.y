%{
#include <stdio.h>
#include <stdlib.h>
#include "colors.h"

void yyerror(const char* s);
%}

%code requires {
#define MAX_TEXT_TOKEN 4096
}

%token KW_ACROSS KW_AGENT KW_ALIAS "alias" KW_ALL KW_AS "as"
%token KW_ASSIGN KW_ATTRIBUTE KW_CHECK KW_CLASS "class" KW_CONVERT "convert"
%token KW_ELSE KW_ELSEIF KW_END "end" KW_ENSURE KW_EXPANDED "expanded"
%token KW_CREATE "create" KW_CURRENT "current" KW_DEBUG KW_DEFERRED "deferred" KW_DO "do"
%token KW_EXPORT "export" KW_EXTERNAL KW_FEATURE "feature" KW_FROM KW_FROZEN "frozen"
%token KW_IF KW_IMPLIES "implies" KW_INHERIT "inherit" KW_INSPECT KW_INVARIANT
%token KW_LIKE KW_LOCAL "local" KW_LOOP KW_NOT "not" KW_NOTE "note"
%token KW_OBSOLETE KW_OLD KW_ONCE "once" KW_ONLY KW_PRECURSOR "precursor"
%token KW_REDEFINE "redefine" KW_RENAME "rename" KW_REQUIRE KW_RESCUE KW_RESULT "result"
%token KW_RETRY KW_SELECT "select" KW_SEPARATE KW_THEN KW_TUPLE "tuple"
%token KW_UNDEFINE "undefine" KW_UNTIL KW_VARIANT KW_VOID KW_WHEN
%token OP_ARRAY_INIT_OPEN "<<" OP_ARRAY_INIT_CLOSE ">>"

%token OP_GREATER ">" OP_LESS "<" OP_ASSIGN ":=" OP_EQUAL "=" OP_NE "/="
%token OP_LE "<=" OP_GE ">=" OP_PLUS "+" OP_MINUS "-" OP_MULT "*"
%token OP_DIV "/" OP_LPARENTHESIS "(" OP_RPARENTHESIS ")" OP_LSQBRACKET "[" OP_RSQBRACKET "]"
%token OP_LBRACE "{" OP_RBRACE "}" OP_COMMA "," OP_COLON ":" OP_SEMICOLON ";"
%token OP_POINT "." OP_ATSIGN "@" OP_QUESTION "?" OP_TILDE "~" OP_EXCLAMATION "!"
%token OP_HASH "#" OP_DOLLAR "$" OP_PERCENT "%" OP_AMPERSAND "&" OP_VBAR "|"
%token OP_CARET "^" OP_AND "and" OP_OR "or" OP_XOR "xor"
%token OP_RANGE ".."

%union {
    long integer;
    double real;
    char character;
    struct {char data[MAX_TEXT_TOKEN]; int length;} string;
    char boolean;
    struct {char data[MAX_TEXT_TOKEN]; int length;} identifier;
}

%token <integer> TYPE_INT
%token <real> TYPE_REAL
%token <character> TYPE_CHAR
%token <string> TYPE_STRING
%token <boolean> TYPE_BOOLEAN
%token <identifier> IDENTIFIER
%token ENDL

%printer {
    fprintf(yyo, GRAMMAR_PRINTER_COLOR "%ld" RESET, $$);
} <integer>

%printer {
    fprintf(yyo, GRAMMAR_PRINTER_COLOR "%.6e" RESET, $$);
} <real>

%printer {
    fprintf(yyo, GRAMMAR_PRINTER_COLOR "'%c'" RESET, $$);
} <character>

%printer {
    fprintf(yyo, GRAMMAR_PRINTER_COLOR "\"%.*s\"" RESET,
            $$.length, $$.data);
} <string>

%printer {
    if ($$)
        fprintf(yyo, GRAMMAR_PRINTER_COLOR "TRUE" RESET);
    else
        fprintf(yyo, GRAMMAR_PRINTER_COLOR "FALSE" RESET);
} <boolean>

%printer {
    fprintf(yyo, GRAMMAR_PRINTER_COLOR "%.*s" RESET,
            $$.length, $$.data);
} <identifier>

%start eiffel_code

/* %left и %right указывает порядкок того, как нужно обрабатывать ряд однотипных операторов. */
/* Внутри одного %left или %right порядок не имеет никакого значения. */
/* Порядок строк %left или %right определяет приоритет оператров: чем номер строки больше, тем больше приоритет этих операций. */

// Приравнивение имеет самый низкий приоритет. Осуществляется в последнюю очередь
%precedence ASSERTION
%precedence ":="

/* Вызовы с опущенными скобками менее приоритетны, чем вызовы со скобками (избегание балтающихся параметров) */ 

%precedence REQUIRE_END
%precedence "once"
%precedence FEATURE_WITHOUT_PARAMETERS 


/* Логические операции */
%left "implies" /* Да он левосторонний */
%left OP_OR OP_XOR "|"
%left OP_AND "&"

/* Операции сравнения */
%nonassoc "=" "/=" "<" ">" "<=" ">="

/* Диапазон */
%left ".."

/* Арифметические операции */
%left "+" "-" 
%left "*" "/" 
%right "^"

/* Унарные арифметические операции */
%precedence KW_NOT KW_OLD "!" UNARY_OPERATOR /* это обозначения чисто для порядка, если что */

/* Вызов */
%precedence REFERENCE_EXPR
%left "[" "]"
%left "(" ")" 
%precedence "."

%%

expression:
/*Терминальные основные типы*/
          TYPE_INT
          | TYPE_REAL
          | TYPE_CHAR
          | TYPE_BOOLEAN
          | TYPE_STRING %prec REFERENCE_EXPR // чтобы не было конфликта с reference_object
          | "once" TYPE_STRING %prec REFERENCE_EXPR
/*Унарные выражния*/
          | "not" expression
          | KW_OLD expression
          | "!" expression
          | "+" expression %prec UNARY_OPERATOR
          | "-" expression %prec UNARY_OPERATOR
/*Бинарные выражния*/
          | expression "or" expression
          | expression "or" KW_ELSE expression %prec OP_OR
          | expression "xor" expression
          | expression "and" expression
          | expression "and" KW_THEN expression %prec OP_AND
          | expression "implies" expression
          | expression "|" expression
          | expression "&" expression
          | expression "=" expression
          | expression "/=" expression
          | expression "<" expression
          | expression ">" expression
          | expression "<=" expression
          | expression ">=" expression
          | expression "+" expression
          | expression "-" expression
          | expression "*" expression
          | expression "/" expression
          | expression "^" expression
/* прочие типы */
          | manifest_array // Инициация массива - может исспользоваться через переопределение оператора(alias) и быть только правым операндом
          | reference_method %prec REFERENCE_EXPR // Вызов функции
          | reference_object %prec REFERENCE_EXPR // Ссылка на объект
          | manifest_tuple // Используется аналигично manifest_array
          ;

expressions_list: expression
               | expressions_list "," expression;

/*Вызовы*/

reference_object: "current" %prec FEATURE_WITHOUT_PARAMETERS
                | "result" %prec FEATURE_WITHOUT_PARAMETERS
                | "create" "{" IDENTIFIER "}" "(" expressions_list ")"
                | "create" "{" IDENTIFIER "}" "(" ")"
                | "create" "{" IDENTIFIER "}" %prec FEATURE_WITHOUT_PARAMETERS
                | reference_object "[" expressions_list "]"
                | reference_method "[" expressions_list "]"
                | TYPE_STRING "[" expressions_list "]" 
                | "once" TYPE_STRING "[" expressions_list "]"
                | "(" expression ")";
    
reference_method: IDENTIFIER %prec FEATURE_WITHOUT_PARAMETERS
                | IDENTIFIER "(" ")"
                | IDENTIFIER "(" expressions_list ")"
                | "precursor" %prec FEATURE_WITHOUT_PARAMETERS
                | "precursor" "(" ")"
                | "precursor" "(" expressions_list ")"
                | "precursor" "{" IDENTIFIER "}" %prec FEATURE_WITHOUT_PARAMETERS
                | "precursor" "{" IDENTIFIER "}" "(" ")"
                | "precursor" "{" IDENTIFIER "}" "(" expressions_list ")"
                | reference_object "." IDENTIFIER %prec FEATURE_WITHOUT_PARAMETERS
                | reference_object "." IDENTIFIER "(" ")"
                | reference_object "." IDENTIFIER "(" expressions_list ")"
                | reference_method "." IDENTIFIER %prec FEATURE_WITHOUT_PARAMETERS
                | reference_method "." IDENTIFIER "(" ")"
                | reference_method "." IDENTIFIER "(" expressions_list ")";

manifest_tuple: "[" "]"
            | "[" expressions_list "]"
            ;

manifest_array: "<<" ">>"
          | "<<" expressions_list ">>"
          ;
   

create_instruction: "create" IDENTIFIER "." IDENTIFIER %prec FEATURE_WITHOUT_PARAMETERS
                  | "create" IDENTIFIER "." IDENTIFIER "(" ")"
                  | "create" IDENTIFIER "." IDENTIFIER "(" expressions_list ")"
                  | "create" "result" "." IDENTIFIER %prec FEATURE_WITHOUT_PARAMETERS
                  | "create" "result" "." IDENTIFIER "(" ")"
                  | "create" "result" "." IDENTIFIER "(" expressions_list ")"
                  | "create" IDENTIFIER
                  | "create" "result"
                  ;
                  
/* Инструкция = команда = стейтмент = одна строчка кода.*/

instruction: reference_object ":=" expression
           | reference_method ":=" expression
           | reference_method
           | create_instruction
           | loop_instruction
           | if_instruction
           | inspect_instruction 
           ;


/* реализация структуры: "следование". Последовательность инструкций к выполнению. */
instruction_list: %empty
                | instruction_list instruction
                | instruction_list ";" {/* Буквально ничего не делать */}; 

/* цикл. вроде похоже на правду? не знаю пока что че сюда дописать... */
loop_instruction: KW_FROM instruction_list
    KW_UNTIL expression
    KW_LOOP
    instruction_list
    "end";


/* условная конструкция. elseif и else необязательны, end обязательно */
if_instruction: KW_IF expression 
    KW_THEN instruction_list
    elseif_list else_section
    "end";

elseif_list: %empty
           | elseif_list KW_ELSEIF expression KW_THEN instruction_list;

else_section: %empty
            | KW_ELSE instruction_list;

/* switch-case (inspect) */
inspect_instruction: KW_INSPECT expression when_list else_section "end";

when_list: %empty
         | when_list KW_WHEN inspect_choices KW_THEN instruction_list;

inspect_choices: inspect_choice
               | inspect_choices "," inspect_choice;

inspect_choice: inspect_constant
              | inspect_constant ".." inspect_constant;

/* это чтобы в семантике можно было проверить на уникальность */
inspect_constant: constant_value
                | IDENTIFIER;

/* CLASS DESCRIPTION SECTION */

// once_end_section: "once" instruction_list "end" 
//                 | "once" instruction_list rescue_section "end"
//                 ;

// do_end_section: "do" instruction_list "end"
//             | "do" instruction_list rescue_section "end"
//             ;

/* контракты */
/* require - предусловие */
require:
      KW_REQUIRE assertion %prec REQUIRE_END
    | KW_REQUIRE KW_ELSE assertion %prec REQUIRE_END
    ;

/* ensure - постусловие */
ensure_opt: %empty
            | KW_ENSURE assertion only_opt
            | KW_ENSURE KW_THEN assertion only_opt;
            ;
only_opt: %empty
         | KW_ONLY
         | KW_ONLY identifier_list;

invariant_opt: %empty
            | KW_INVARIANT assertion
            ;
rescue_opt: %empty | rescue_section;
rescue_section: KW_RESCUE instruction_list
            | KW_RESCUE instruction_list KW_RETRY
            ;

assertion: %empty
        | assertion expression %prec ASSERTION
        | assertion IDENTIFIER ":" expression %prec ASSERTION
        | assertion ";"
        ;

named_variables_list: identifier_list ":" type semi_opt | named_variables_list identifier_list ":" type semi_opt;

local_method_variables: "local" | "local" named_variables_list;

routine_section:  "do" instruction_list ensure_opt rescue_opt "end" 
                | "once" instruction_list ensure_opt rescue_opt "end"     
                | "deferred" ensure_opt rescue_opt "end"
                | require  "do" instruction_list  ensure_opt rescue_opt "end"
                | require  "once" instruction_list  ensure_opt rescue_opt "end"
                | require  "deferred" ensure_opt rescue_opt "end"
                | local_method_variables "do" instruction_list ensure_opt rescue_opt "end"
                | local_method_variables "once" instruction_list  ensure_opt rescue_opt "end"
                | local_method_variables "deferred" ensure_opt rescue_opt "end"
                | require local_method_variables "do" instruction_list ensure_opt rescue_opt "end"
                | require local_method_variables "once" instruction_list  ensure_opt rescue_opt "end"
                | require local_method_variables "deferred" ensure_opt rescue_opt "end"
                ;



convert_opt: %empty | "convert";

feature_definition_instruction: identifier_list ":" type  // простое объявление 1+ полей
            | identifier_list ":" type routine_section // Объявление 1+ функции без аргументов
            | identifier_list "(" ")" ":" type routine_section // альтернативное объявление 1+ функции без аргументов
            | identifier_list "(" named_variables_list ")" ":" type routine_section // объявление 1+ функции с аргументами
            | identifier_list routine_section // Объявление 1+ процедуры без аргументов
            | identifier_list "(" named_variables_list ")" routine_section // объявление 1+ процедуры с аргументами

            // Объявления алиасов (перегрузки) отличается только частью: "alias" TYPE_STRING convert_opt
            | identifier_list "alias" TYPE_STRING convert_opt ":" type routine_section // Объявление 1+ функции без аргументов
            | identifier_list "alias" TYPE_STRING convert_opt "(" ")" ":" type routine_section // альтернативное объявление 1+ функции без аргументов
            | identifier_list "alias" TYPE_STRING convert_opt "(" named_variables_list ")" ":" type routine_section // объявление 1+ функции с аргументами
            | identifier_list "alias" TYPE_STRING convert_opt routine_section // Объявление 1+ процедуры без аргументов
            | identifier_list "alias" TYPE_STRING convert_opt "(" named_variables_list ")" routine_section // объявление 1+ процедуры с аргументами
            ;

constant_value: TYPE_INT /* Константный атрибут класса (значение задаётся литералом) */
              | TYPE_REAL
              | "+" TYPE_INT
              | "-" TYPE_INT
              | "+" TYPE_REAL
              | "-" TYPE_REAL
              | TYPE_CHAR
              | TYPE_STRING
              | TYPE_BOOLEAN;
constant_definition: identifier_list ":" type "=" constant_value;

/* Последовательное перечисление фич класса, будь то рутина или атрибут. */
feature_list: %empty
            | feature_list feature_definition_instruction semi_opt
            | feature_list "frozen" feature_definition_instruction semi_opt
            | feature_list constant_definition semi_opt;

/* Список идентификаторов произвольной длинны. Через запятую, т.к. используется в указании доступов. */
identifier_list: IDENTIFIER
               | identifier_list "," IDENTIFIER;

/* Заголовок объявления класса */
class_definition_header: "class" IDENTIFIER  
            | header_mark "class" IDENTIFIER 
            | "class" IDENTIFIER formal_generics
            | header_mark "class" IDENTIFIER formal_generics
            ;

header_mark:  "frozen"
            | "deferred"
            | "expanded"
            ;

/* Genericity */

/* Формалные параметры */
formal_generics: "[" formal_generic_list "]"
            ;

formal_generic_list: formal_generic 
            | formal_generic_list "," formal_generic
            ;

formal_generic:
            IDENTIFIER constraint_opt
            | "frozen" IDENTIFIER constraint_opt
            ;

/*пересмотреть create и rename секции в ограничениях формальных параметров */     

constraint_opt: %empty
            | "-" ">" constraint_type class_constructors_end_section
            | "-" ">" "{" constraint_type_list "}" class_constructors_end_section
            ;

constraint_type_list:
            constraint_type
            | constraint_type_list "," constraint_type
            ;

constraint_type:
            type
            | type "rename" rename_list "end"
            ;

/*Конструктор использующийся в формальном generic */ 
class_constructors_end_section: %empty
            | "create" identifier_list "end" 
            ;

/* Фактичекие параметры */

actual_generics: "[" type_list "]"
            ;

type_list: type
            | type_list "," type
            ;

semi_opt: %empty
        | ";";

tuple_type: "tuple" "[" tuple_define_content_sure_unnamed "]"
          | "tuple" "[" identifier_list "]"
          | "tuple" "[" named_variables_list "]"
          | "tuple" "[" "]"
          | "tuple"
          ;

tuple_define_content_sure_unnamed: definetly_type
                                 | tuple_define_content_sure_unnamed "," type
                                 | identifier_list "," definetly_type;

definetly_type: tuple_type | IDENTIFIER actual_generics; // Что-то, что однозначно является типом данных

type: IDENTIFIER | definetly_type; 


/* Описание секции о наследовании в классе */
class_inheritance_section:  %empty 
            | "inherit" parent_list 
            | "inherit" 
            ;

parent_list: parent
               | parent_list parent
               | parent_list ";" parent
               ;

parent: type
            | type inherit_feature_adaptation
            ;

/* Адаптация уналедованных features */
inherit_feature_adaptation:
      "undefine" identifier_list redefine_section rename_section export_section select_section "end"
    | "redefine" identifier_list rename_section export_section select_section "end"
    | "rename" rename_list export_section select_section "end"
    | "export" export_list select_section "end"
    | "select" identifier_list "end"
    ;

redefine_section: %empty
            | "redefine" identifier_list
            ;

rename_section: %empty
            | "rename" rename_list
            ;

rename_list: rename_pair
            | rename_list "," rename_pair
            ;

rename_pair: IDENTIFIER "as" IDENTIFIER
            ;

export_section: %empty
            | "export" export_list 
            ;

export_list: export_item
            | export_list export_item
            ;

export_item: "{" identifier_list "}" identifier_list
            ;
            

select_section: %empty
            | "select" identifier_list
            ;


/* Описание секции перечисления конструкторов класса */
class_constructors_section:  %empty | "create" identifier_list;

/* Описание секции фич класса */
class_features_section: "feature" feature_list
                      | "feature" "{" identifier_list "}" feature_list;

multiple_class_features_sections: %empty
                                | multiple_class_features_sections class_features_section;

/* Полное описание объявления класса */
class_definition: class_definition_header class_inheritance_section class_constructors_section multiple_class_features_sections invariant_opt "end";


/* EIFFEL LANGUAGE FILE STRUCTURE */

/* ПРИМИТИВНЕЙШАЯ реализация секции заметок */
note_section: "note" note_fields_list;

/* Список полей заметок произвольной длинны. */
note_fields_list: note_field
                | note_fields_list note_field;

/* Одно поле из заметок. TODO: А там только строки могут быть? */
note_field: IDENTIFIER ":" TYPE_STRING;

/* Корневая сущность, являющаяся всем кодом в файле эйфеля. */
eiffel_code: one_class
            | eiffel_code one_class
            ; 

one_class: class_definition
           | note_section class_definition;

%%

void yyerror(const char* s) {
    fprintf(stderr, "Parse error: %s\n", s);
    exit(1);
}
