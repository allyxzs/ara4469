# Command-line demo for ARA 4469 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4469"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4469.summary(lang)
puts Ara4469.privacy_note(lang)
puts
puts "== Ideas =="
Ara4469::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4469.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4469.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4469.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4469::Task.new("venue", true), Ara4469::Task.new("cake")]
guests = [Ara4469::Guest.new("Ana", 1, true), Ara4469::Guest.new("Bob", 1)]
moments = [Ara4469::Moment.new("19:00", "arrival"), Ara4469::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4469.tasks_done(tasks)}/#{tasks.size} (#{Ara4469.progress(Ara4469.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4469.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4469.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4469.budget_share(195.5, guests.size)}"
puts Ara4469.retrospective(moments, lang)
puts Ara4469.welcome("Allyson", lang)
