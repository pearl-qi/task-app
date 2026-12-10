module Api
  module V1
    class TasksController < ActionController::API
      rescue_from ActiveRecord::RecordNotFound, with: :not_found

      # GET /api/v1/tasks
      def index
        render json: Task.all
      end

      # GET /api/v1/tasks/:id
      def show
        render json: Task.find(params[:id])
      end

      # POST /api/v1/tasks
      def create
        task = Task.new(task_params)
        if task.save
          render json: task, status: :created, location: api_v1_task_url(task)
        else
          render json: { errors: task.errors }, status: :unprocessable_content
        end
      end

      private

      def task_params
        params.expect(task: [ :title, :description, :done ])
      end

      def not_found
        render json: { error: "Task not found" }, status: :not_found
      end
    end
  end
end
