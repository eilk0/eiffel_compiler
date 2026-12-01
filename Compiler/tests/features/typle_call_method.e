
class TUPLE_TEST

create
    make

feature

    make
        local
            numbers: TUPLE [INTEGER, INTEGER, INTEGER]
            person: TUPLE [name: STRING; age: INTEGER; weight: REAL]
            empty_data: TUPLE []
            empty_data_2: TUPLE
            mixed: TUPLE [number: INTEGER; message: STRING; flag: BOOLEAN]
            nested: TUPLE [
                number: INTEGER;
                details: TUPLE [label: STRING; value: REAL]
            ]
            returned: TUPLE [name: STRING; age: INTEGER]
        do
           
            numbers := [10, 20, 30]
            numbers.integer_item (1)
            numbers.integer_item (2)
            numbers.integer_item (3)

            
            ([10, 20, 30]).integer_item (1)
            ([10, 20, 30]).integer_item (2)
            ([10, 20, 30]).integer_item (3)

           
            numbers[1]
            numbers[2]
            numbers[3]

           
            ([10, 20, 30])[1]
            ([10, 20, 30])[2]
            ([10, 20, 30])[3]

            
            person := ["Alice", 21, 55.5]
            person.name
            person.age
            person.weight

           
            mixed := [100, "Hello", True]
            mixed.number
            mixed.message
            mixed.flag

            
            nested := [42, ["Nested", 3.14]]
            nested.number
            nested.details.label
            nested.details.value

           
            returned := get_person
            returned.name
            returned.age

           
            get_first (numbers)

            n
            get_first ([100, 200, 300])

           
            person.name

          
            numbers.count
        end

    get_person: TUPLE [name: STRING; age: INTEGER]
        do
            Result := ["Bob", 25]
        end

    get_first (data: TUPLE [INTEGER, INTEGER, INTEGER]): INTEGER
        do
            Result := data.integer_item (1)
        end

end
