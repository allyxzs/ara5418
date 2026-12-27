# Command-line demo for ARA 5418 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5418"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5418.summary(lang)
puts Ara5418.privacy_note(lang)
puts
puts "== Ideas =="
Ara5418::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5418.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5418.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5418.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5418::Task.new("venue", true), Ara5418::Task.new("cake")]
guests = [Ara5418::Guest.new("Ana", 1, true), Ara5418::Guest.new("Bob", 1)]
moments = [Ara5418::Moment.new("19:00", "arrival"), Ara5418::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5418.tasks_done(tasks)}/#{tasks.size} (#{Ara5418.progress(Ara5418.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5418.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5418.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5418.budget_share(195.5, guests.size)}"
puts Ara5418.retrospective(moments, lang)
puts Ara5418.welcome("Allyson", lang)
