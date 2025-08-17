require './lib/calculadora'

calc = Calculadora.new

puts "=== Calculadora Ruby ==="

loop do
  puts "\nEscolha a operação:"
  puts "1. Soma"
  puts "2. Subtração"
  puts "3. Multiplicação"
  puts "4. Divisão"
  puts "5. Sair"
  print "Opção: "
  opcao = gets.chomp.to_i

  break if opcao == 5

  print "Digite o primeiro número: "
  a = gets.chomp.to_f
  print "Digite o segundo número: "
  b = gets.chomp.to_f

  resultado = case opcao
              when 1 then calc.soma(a, b)
              when 2 then calc.subtrai(a, b)
              when 3 then calc.multiplica(a, b)
              when 4
                begin
                  calc.divide(a, b)
                rescue => e
                  e.message
                end
              else
                "Opção inválida"
              end

  puts "Resultado: #{resultado}"
end

puts "Obrigado por usar a Calculadora Ruby!"
