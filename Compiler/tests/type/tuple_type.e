class
	TUPLE_TEST


feature
-- t1 : tuple
-- t2: tuple [INTEGER]
-- t3: tuple [INTEGER, STRING]
-- t4: tuple [name, subname: STRING; age: INTEGER]
-- t5: tuple [INTEGER, details: tuple [STRING, INTEGER]]
-- t6: tuple [name: STRING  INTEGER, details: tuple [STRING, INTEGER]]

t1: TUPLE
t2: TUPLE [INTEGER]
t3: TUPLE [INTEGER, STRING]
t5: TUPLE [details: TUPLE [STRING, INTEGER]]
t6: TUPLE [name: STRING age: INTEGER]
end
