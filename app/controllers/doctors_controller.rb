class DoctorsController < ActionController::Base
  #list all doctor
  def index
    @doctors = Doctor.all
  end

  def show
    @doctor = Doctor.find_or_create_by(params[:doctor_id])
  end

  
  def new
    @doctor = Doctor.new
  end

 
  def create
    @doctor = Doctor.new(doctor_params)
    if @doctor.save
      redirect_to doctors_path, notice: "Doctor registered successfully!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @doctor = Doctor.find(params[:id])
  end

  def update
    @doctor = Doctor.find(params[:id])
    if @doctor.update(doctor_params)
      redirect_to doctor_path(@doctor), notice: "Doctor updated!"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @doctor = Doctor.find(params[:id])
    @doctor.destroy
    redirect_to doctors_path, notice: "Doctor record deleted."
  end

  private

  def doctor_params
    params.require(:doctor).permit(:name, :qualification, :specialization, :availability)
  end
end