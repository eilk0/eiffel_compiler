
class GRAMMAR_COVERAGE_TEST

create
    make

feature

    make
        local
            number: INTEGER
            text: STRING
            numbers: ARRAY [INTEGER]
            matrix: ARRAY [ARRAY [INTEGER]]
            person: PERSON --допустим он гдето есть 
            data: TUPLE [INTEGER, STRING]
            named_data: TUPLE [name: STRING; age: INTEGER]
            mixed_data: TUPLE [INTEGER, name: STRING]
        do
            -- Простые присваивания и выражения
            number := 10
            number := 10 + 20 * 3
            number := (10 + 20) * 3
            number := -number
            number := number + 1

            -- Логические выражения и сравнения
            if number > 0 and then number < 100 then
                number := number + 1
            elseif number = 0 or else number < 0 then
                number := 1
            else
                number := 0
            end

            -- Строковые литералы и конкатенация
            text := "Hello"
            text := "Hello" + " World"
            text := once "Permanent string"

            -- Обращение к символам строковых констант
            text := "Hello"[1]
            text := ("Hello")[2]
            text := (once "Hello")[3]

            -- Одномерный массив
            create numbers.make (1, 10)
            numbers.put (100, 1)
            number := numbers.item (1)
            number := numbers[1]
            number := numbers.count
            number := numbers.lower
            number := numbers.upper

            -- Двумерный массив через вложенный ARRAY
            create matrix.make (1, 5)
            matrix[1].put (42, 2)
            number := matrix[1][2]

            -- Вызовы routines
            number := add (10, 20)
            number := get_number
            print_number (number)
            empty_routine

            -- Создание объекта
            create person.make ("Alex", 21)
            person.set_age (22)
            number := person.get_age

            -- Кортежи
            data := [10, "Hello"]
            named_data := ["Alex", 21]
            mixed_data := [10, "Alex"]

            -- Условная конструкция
            if number > 10 then
                number := 10
            end

            -- Цикл
            from
                number := 0
            until
                number >= 5
            loop
                number := number + 1
            end

            -- Inspect
            inspect number
            when 0 then
                number := 10
            when 1, 2, 3 then
                number := 20
            when 4 .. 10 then
                number := 30
            else
                number := 0
            end

            -- Массив с пустой и непустой инициализацией
            numbers := << >>
            numbers := << 1, 2, 3, 4 >>

            -- Пустой и непустой manifest tuple
            data := []
            data := [1, "text"]

            -- Вложенные вызовы
            number := add (add (1, 2), add (3, 4))
        end

    add (a: INTEGER; b: INTEGER): INTEGER
        do
            Result := a + b
        end

    get_number: INTEGER
        do
            Result := 42
        end

    print_number (value: INTEGER)
        do
            print(value + 1)
        end

    empty_routine
        do
        end

    once_function: STRING
        once
            Result := "Created once"
        end

    once_procedure
        once
            print_number (10)
        end

end
