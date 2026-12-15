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

	magicA, magicB
		do
			print ("Hello Eiffel World!%N")
		end


feature {NONE}

	make
		do
			magicA
			magicB
		end
end
