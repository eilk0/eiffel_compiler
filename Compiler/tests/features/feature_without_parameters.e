class FEATURE_WITHOUT_PARAMETERS_TEST

create
    make

feature

    make
        local
            x: INTEGER
        do
            zero_arg
            Current.zero_arg

            Current.zero_arg_with_parens ()
            Current.one_arg (1)
            Current.two_args (1, 2)

            (Current).one_arg (1)
            (Current).zero_arg

            precursor
            precursor ()
            precursor (1)
            precursor (1, 2)

            create {SOME_CLASS}.zero_arg
            create {SOME_CLASS}.zero_arg_with_parens ()
            create {SOME_CLASS}.one_arg (1)

            create some_obj
            create some_obj.zero_arg
            create some_obj.zero_arg_with_parens ()
            create some_obj.one_arg (1)

            x := Current.zero_arg
            x := Current.one_arg (1)
        end

    zero_arg
        do
        end

    one_arg (a: INTEGER)
        do
        end

    two_args (a: INTEGER; b: INTEGER)
        do
        end

    zero_arg_with_parens (): INTEGER
        do
            Result := 0
        end

end
