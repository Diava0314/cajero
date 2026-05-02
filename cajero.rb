saldo = 1000

loop do 
  puts "Bienvenido al cajero automatico"
  puts "1. Consultar saldo"
  puts "2. Retirar dinero"
  puts "3. Ingresar dinero"
  puts "4. Salir"

  opcion = gets.chomp.to_i

  case opcion
  when 1
    puts "Tu saldo es de $#{saldo}."
  when 2 
    puts "¿Cuanto deseas retirar?"
    retirar = gets.chomp.to_i
    if saldo < retirar
      puts "No tienes todo ese monto, andas alusin"
    elsif saldo == retirar 
      puts "Quedaste en 0, no andes gastando tanto"
      saldo -= retirar
    elsif saldo > retirar 
      saldo -= retirar
      puts "saldo restante $#{saldo}"
      puts "1. Regresar al menu"
      salida = gets.chomp
      if salida == "1"
      elsif salida.empty?
        puts "Ingresa una opcion valida"
      end
    end
  when 3
   puts "Cuando dinero deseas agregar"
   ingresar = gets.chomp
   saldo += ingresar.to_i
   puts "Tu saldo actual es de $#{saldo}"
   puts "1. Regresar al menu"
   salida = gets.chomp
   if salida == "1"
   elsif salida.empty?
     puts "Ingresa una opcion valida"
   end 
  when 4
    puts "Vuelve pronto"
    break
  else
    puts "Ingresa una opcion valida"
  end
end