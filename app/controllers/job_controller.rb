class JobController < ApplicationController
    def index
        @jobs = Job.where.not(status: "completed").where(due: Date.current)
    end

    def completed
        @completed_jobs = Job.where(status: "completed").reverse
    end

    def upcoming
        @upcoming_jobs = Job.where(due: Date.tomorrow..).where.not(status: "completed")
    end

    def new
        @job = Job.new(repeat_cycle: :never)
    end

    def edit
        @job = Job.find(params[:id])
    end

    def create
        Job.create!(job_params.merge(status: :pending))

        redirect_to root_path
    end

    def update
        Job.find(params[:id]).update!(job_params)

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

    private

    def job_params
        params.require(:job).permit(:title, :notes, :repeat_cycle, :due)
    end
end
