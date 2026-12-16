class TEST
feature
    make
    do
        -- проверка обычных вызовов
        doMagic1
        doMagic2()
        doMagic3(a, "123", 5)
        
        child.doMagic1
        child.doMagic2()
        child.doMagic3(a, "123", 5)

        -- проверка методов в объектах внутри массива
        array[5].doMagic1
        array[5].doMagic2()
        array[5].doMagic3(a, "123", 5)

    end
end
