class JobController < ApplicationController
    def index
        @jobs = Job.all.reverse
    end

    def completed
        @completed = Job.where(status: "completed")

        redirect_to root_path
    end

    def new
        @job = Job.new
    end

    def edit
        @job = Job.find(params[:id])
    end

    def create
        p = params

        Job.create!(title: p[:title], notes: p[:notes], repeat_cycle: p[:repeat_cycle].to_i, status: p[:status].to_i, due: Date.today + 1)

        redirect_to root_path
    end

    def complete_job
        Job.find(params[:id]).mark_completed

        redirect_to root_path
    end

    def destroy
        puts "FUCK"
        Job.find(params[:id]).destroy

        redirect_to root_path
    end
end
