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

	featureA, featureB alias "()" (index: INTEGER)
		do
			print("a = " + (index+5).out + "%N")
		end


feature {NONE}

	make
	local
		a: APPLICATION
		do
			a := current
			a(5)
		end
end
