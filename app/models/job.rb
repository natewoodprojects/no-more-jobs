class Job < ApplicationRecord
  enum :repeat_cycle, {
    never: 0,
    daily: 1,
    weekly: 2,
    monthly: 3
  }

  enum :status, {
    pending: 0,
    in_progress: 1,
    completed: 2
  }

  def next_due

  end

  def due_display
    if self.due 
      self.due.strftime("%A, %B %-d, %Y")
    else
      "never"
    end
  end

  def mark_completed
    self.update!(status: 2)

    unless self.repeat_cycle == "never"
      Job.create!(title: self.title, notes: self.notes, status: 0, repeat_cycle: self.repeat_cycle, due: next_due)
    end
  end

  def next_due
    case self.repeat_cycle
    when "daily"
      if self.due.friday?
        self.due + 3
      else 
        self.due.next_day
      end
    when "weekly"
      self.due + 7
    when "monthly"
      self.due.next_month
    when "yearly"
      self.due.next_year
    end
  end
end