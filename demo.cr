# Command-line demo for ARA 5788 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5788"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5788.summary(lang)
puts Ara5788.privacy_note(lang)
puts
puts "== Ideas =="
Ara5788::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5788.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5788.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5788.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5788::Task.new("venue", true), Ara5788::Task.new("cake")]
guests = [Ara5788::Guest.new("Ana", 1, true), Ara5788::Guest.new("Bob", 1)]
moments = [Ara5788::Moment.new("19:00", "arrival"), Ara5788::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5788.tasks_done(tasks)}/#{tasks.size} (#{Ara5788.progress(Ara5788.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5788.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5788.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5788.budget_share(195.5, guests.size)}"
puts Ara5788.retrospective(moments, lang)
puts Ara5788.welcome("Allyson", lang)
