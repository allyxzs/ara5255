# Command-line demo for ARA 5255 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5255"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5255.summary(lang)
puts Ara5255.privacy_note(lang)
puts
puts "== Ideas =="
Ara5255::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5255.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5255.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5255.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5255::Task.new("venue", true), Ara5255::Task.new("cake")]
guests = [Ara5255::Guest.new("Ana", 1, true), Ara5255::Guest.new("Bob", 1)]
moments = [Ara5255::Moment.new("19:00", "arrival"), Ara5255::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5255.tasks_done(tasks)}/#{tasks.size} (#{Ara5255.progress(Ara5255.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5255.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5255.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5255.budget_share(195.5, guests.size)}"
puts Ara5255.retrospective(moments, lang)
puts Ara5255.welcome("Allyson", lang)
