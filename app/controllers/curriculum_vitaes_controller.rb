class CurriculumVitaesController < ApplicationController
  notifications only: %i[show new edit]
  before_action :set_cv, only: %i[show edit update]

  def show; end

  def new
    @cv = CurriculumVitae.new
  end

  def edit; end

  def create
    @cv = CurriculumVitae.new(compacted_params)
    @cv.user = Current.user

    if @cv.save
      redirect_to curriculum_vitae_path(@cv), notice: t(:created_resume)
    else
      redirect_to new_curriculum_vitae_path, alert: t(:invalid_resume)
    end
  end

  def update
    if @cv.update(compacted_params)
      redirect_to curriculum_vitae_path(@cv), notice: t(:updated_resume)
    else
      redirect_to edit_curriculum_vitae_path(@cv), alert: t(:invalid_resume)
    end
  end

  def destroy
    Current.user.curriculum_vitae&.destroy

    redirect_to settings_path, notice: t(:deleted_resume)
  end

  private

  def cv_params
    params.expect(curriculum_vitae: { resume: {
                    basics: [:name, :label, :image, :email, :phone, :summary,
                             {
                               location: %i[address postalCode city countryCode region]
                             }, profiles: [%i[network username url]]],
                    work: [[:name, :location, :description, :position, :url, :startDate, :endDate, :summary,
                            { highlights: [] }]],
                    education: [%i[institution url area]]
                  } })
  end

  def set_cv
    @cv = Current.user.curriculum_vitae

    redirect_to settings_path, alert: t(:resume_does_not_exist) if @cv.blank?
  end

  def compacted_params
    cv_compacted_params = cv_params
    cv_compacted_params.dig(:resume, :basics, :profiles)&.each(&:compact_blank!)
    cv_compacted_params.dig(:resume, :work)&.each(&:compact_blank!)
    cv_compacted_params.dig(:resume, :education)&.each(&:compact_blank!)
    cv_compacted_params
  end
end
