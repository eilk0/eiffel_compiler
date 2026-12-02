class ALIAS_TEST

feature

    value: INTEGER

    make (a_value: INTEGER)
        do
            value := a_value
        end

    infix alias "+" (other: VECTOR): VECTOR
        do
            create Result.make (value + other.value)
        end

    prefix alias "-": VECTOR
        do
            create Result.make (-value)
        end

    item alias "[]" (index: INTEGER): INTEGER
        do
            Result := value + index
        end

end
 