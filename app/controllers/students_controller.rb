class StudentsController < ApplicationController
    before_action :set_student, only: [ :show, :edit, :update, :destroy ]

    def index
        @students = Student.all
    end

    def new
        @student = Student.new
    end

    def create
        @student = Student.new(
            student_params
        )
        if @student.save
            redirect_to students_path,
            notice: "Student registered successfully"
        else
            render :new, status: :unprocessable_entity
        end
    end

    def show
    end

    def edit
    end

    def update
        if @student.update(student_params)
            redirect_to student_path(@student),
            notice: "Student updated successfully"
        else
            render :edit, status: :unprocessable_entity
        end
    end

    def destroy
        @student.destroy
        redirect_to students_path, status: :see_other,
        notice: "Student deleted successfully"
    end

    private
    def student_params
        params.require(:student).permit(
            :first_name,
            :last_name,
            :email,
            :age,
            :class_room,
            :gender,
            :section
        )
    end

    def set_student
        @student = Student.find(params[:id])
    end
end