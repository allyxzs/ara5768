# Command-line demo for ARA 5768 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5768"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5768.summary(lang)
puts Ara5768.privacy_note(lang)
puts
puts "== Ideas =="
Ara5768::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5768.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5768.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5768.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5768::Task.new("venue", true), Ara5768::Task.new("cake")]
guests = [Ara5768::Guest.new("Ana", 1, true), Ara5768::Guest.new("Bob", 1)]
moments = [Ara5768::Moment.new("19:00", "arrival"), Ara5768::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5768.tasks_done(tasks)}/#{tasks.size} (#{Ara5768.progress(Ara5768.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5768.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5768.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5768.budget_share(195.5, guests.size)}"
puts Ara5768.retrospective(moments, lang)
puts Ara5768.welcome("Allyson", lang)
