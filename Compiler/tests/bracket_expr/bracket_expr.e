
class ARRAY_TESTS

create
    make

feature

    make
        local
            numbers: ARRAY [INTEGER]
            empty_numbers: ARRAY [INTEGER]
            real_numbers: ARRAY [REAL_64]
            words: ARRAY [STRING]
            nested: ARRAY [ARRAY [INTEGER]]
            result_value: INTEGER
        do
           

         
            create numbers.make_filled (0, 1, 5)

           
            create empty_numbers.make_empty

           
            numbers [1] := 10
            numbers [2] := 20
            numbers [3] := 30

           
            print (numbers [1].out + "%N")
            print (numbers [2].out + "%N")

          
            numbers := <<10, 20, 30, 40>>

            
            empty_numbers := <<>>

         
            numbers := <<10 + 5, 20 * 2, 30 - 10>>

            
            words := <<"Eiffel", "Gobo">>
            real_numbers := <<1.5, 2.5, 3.5>>

           
            nested := <<<<1, 2>>, <<3, 4>>>>

          
            print (nested [1] [1].out + "%N")
            print (nested [2] [2].out + "%N")

           
            nested [1] [2] := 999

         
            result_value := numbers [1 + 1]

           
            result_value := nested [1] [2]

        
            numbers [2 + 1] := 100

       
            numbers := <<1, 2, 3, 4, 5, 6>>

        end

end

