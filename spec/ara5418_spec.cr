require "spec"
require "../src/ara5418"

describe Ara5418 do
  it "identifies itself in three languages" do
    Ara5418.summary("en").should contain("ARA 5418")
    Ara5418.summary("pt").should contain("ARA 5418")
    Ara5418.summary("es").should contain("ARA 5418")
  end

  it "has ideas in EN, PT and ES" do
    Ara5418::IDEAS.size.should eq(4)
    Ara5418::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara5418.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara5418::Task.new("a", true), Ara5418::Task.new("b")]
    Ara5418.tasks_done(tasks).should eq(1)
    guests = [Ara5418::Guest.new("Ana", 1, true), Ara5418::Guest.new("Bob", 2)]
    Ara5418.confirmed_count(guests).should eq(1)
    Ara5418.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara5418.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara5418::Moment.new("20:00", "toast"), Ara5418::Moment.new("19:00", "arrival")]
    Ara5418.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara5418.search_ideas("", "en").size.should eq(4)
    Ara5418.privacy_note("en").should contain("device")
    Ara5418.privacy_note("pt").should contain("aparelho")
    Ara5418.privacy_note("es").should contain("dispositivo")
  end
end
