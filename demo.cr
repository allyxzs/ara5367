# Command-line demo for ARA 5367 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5367"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5367.summary(lang)
puts Ara5367.privacy_note(lang)
puts
puts "== Ideas =="
Ara5367::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5367.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5367.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5367.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5367::Task.new("venue", true), Ara5367::Task.new("cake")]
guests = [Ara5367::Guest.new("Ana", 1, true), Ara5367::Guest.new("Bob", 1)]
moments = [Ara5367::Moment.new("19:00", "arrival"), Ara5367::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5367.tasks_done(tasks)}/#{tasks.size} (#{Ara5367.progress(Ara5367.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5367.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5367.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5367.budget_share(195.5, guests.size)}"
puts Ara5367.retrospective(moments, lang)
puts Ara5367.welcome("Allyson", lang)
