# Command-line demo for ARA 5479 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5479"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5479.summary(lang)
puts Ara5479.privacy_note(lang)
puts
puts "== Ideas =="
Ara5479::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5479.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5479.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5479.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5479::Task.new("venue", true), Ara5479::Task.new("cake")]
guests = [Ara5479::Guest.new("Ana", 1, true), Ara5479::Guest.new("Bob", 1)]
moments = [Ara5479::Moment.new("19:00", "arrival"), Ara5479::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5479.tasks_done(tasks)}/#{tasks.size} (#{Ara5479.progress(Ara5479.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5479.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5479.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5479.budget_share(195.5, guests.size)}"
puts Ara5479.retrospective(moments, lang)
puts Ara5479.welcome("Allyson", lang)
