note
	description: "project application root class"
	date: "$Date$"
	revision: "$Revision$"

class
	APPLICATION

inherit
	ARGUMENTS_32

create
	make


feature
	valueA: INTEGER
	valueB: INTEGER
	valueC, valueD: INTEGER

	magicA, magicB (arg: INTEGER): INTEGER
		do
			RESULT := 15 + arg
		end

	featureA, featureB alias "[]" (index: INTEGER): INTEGER
		do
			result := index+5
		end


feature {NONE}

	make
	local
		a, b: INTEGER
		do
			a := magicA(1)
			b := magicB(2)
			print("a = " + current[1].out + "%N")
			print("b = " + current[55].out + "%N")
			print("a = " + featureA(1).out + "%N")
			print("b = " + featureB(55).out + "%N")
		end
end
