class JobController < ApplicationController
    def index
        @jobs = Job.all.reverse
    end

    def completed
        @completed = Job.where(status: "completed")
    end

    def new

    end

    def create
        p = params
        puts "FUCK YES IT HIT"

        Job.create!(title: p[:title], notes: p[:notes], repeat_cycle: p[:repeat_cycle].to_i, status: p[:status].to_i, due: Date.today + 1)

        redirect_to root_path
    end

    def complete_job
        Job.find(params[:id]).mark_completed
    end
end
