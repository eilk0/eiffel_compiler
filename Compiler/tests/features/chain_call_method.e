class DOT_EXPRESSION_TEST

create
    make

feature

    make
        local text: STRING
        do
          get_text.count

          (get_text).count

          (get_text + " World").count
        
          (get_text.substring (1, 3)).count

          get_text.pupa 
          (1, 3).coppunt()

          print (get_text.twin.count)


        get_text.substring (1, get_text.count).count
   

        get_text.substring (1, 3).substring (1, 2).count
    
        (get_text + " World").substring (1, 5).count
    

        get_text.twin.substring (1, 3).count
     

        Current.out.count
      

        text := get_text
        text.count

        
   

        get_text.substring (get_text.count - 2, get_text.count).twin.count
 
        
        end

    get_text: STRING
        do
            Result := "Hello"
            print (result.count)
        end

end
