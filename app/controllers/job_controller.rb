class JobController < ApplicationController
    def index
        @jobs = Job.all
    end

    def completed
        @completed = Job.where(status: "completed")
    end

    def new

    end

    def create

    end

    def complete_job
        Job.find(params[:id]).mark_completed
    end
end
