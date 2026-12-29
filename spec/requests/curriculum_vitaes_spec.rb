require 'rails_helper'

RSpec.describe 'CurriculumVitaes', type: :request do
  let(:user) { create(:user) }
  let(:resume_params) do
    {
      curriculum_vitae: {
        resume: {
          basics: {
            name: 'John Doe',
            label: 'Programmer',
            image: 'test.png',
            email: 'john@gmail.com',
            phone: '1234567890',
            summary: 'Test Summary',
            location: {
              address: '123 Test Street',
              postalCode: '12345',
              city: 'San Francisco',
              countryCode: 'US',
              region: 'California'
            },
            profiles: [
              {
                network: 'Twitter',
                username: 'John',
                url: 'https://example.com'
              },
              {
                network: 'Facebook',
                username: 'John',
                url: ''
              }
            ]
          },
          work: [
            {
              name: 'Company',
              location: ' Menlo Park, CA',
              description: 'Social Media Company',
              position: 'President',
              url: 'http://facebook.example.com',
              startDate: '2025-12-06',
              endDate: '2026-12-06',
              summary: 'Position summary',
              highlights: [
                'Build an algorithm for artist to detect if their music was violating copy right infringement laws'
              ]
            },
            {
              name: 'Company 1',
              location: 'New York',
              description: 'Architecture',
              position: 'CFO',
              url: '',
              startDate: '2025-05-06',
              endDate: '2026-06-06',
              summary: 'Position summary 1',
              highlights: []
            }
          ],
          education: [
            {
              institution: 'Harvard',
              url: 'http://facebook.example.com',
              area: 'Arts'
            },
            {
              institution: 'Yale',
              url: '',
              area: 'Science'
            }
          ]
        }
      }
    }
  end

  before do
    session = create(:session, user: user)
    allow(Current).to receive_messages(session: session, user: user)
  end

  describe 'GET /show' do
    it 'returns http success' do
      create(:curriculum_vitae, user: user)

      get '/curriculum_vitaes/show'

      expect(response).to have_http_status(:success)
    end

    it 'redirects if cv does not exist' do
      get '/curriculum_vitaes/show'

      expect(response).to redirect_to(settings_path)
    end

    it 'renders flash if cv does not exist' do
      get '/curriculum_vitaes/show'

      expect(flash[:alert]).to eq('Resume does not exist')
    end
  end

  describe 'GET /new' do
    it 'returns http success' do
      get '/curriculum_vitaes/new'
      expect(response).to have_http_status(:success)
    end
  end

  describe 'GET /edit/:id/edit' do
    let(:cv) { create(:curriculum_vitae, user: user) }

    it 'returns http success' do
      get edit_curriculum_vitae_path(cv)
      expect(response).to have_http_status(:success)
    end
  end

  describe 'POST /create' do
    it 'redirects to resume for success' do
      post curriculum_vitaes_path, params: resume_params

      expect(response).to redirect_to(curriculum_vitae_path(CurriculumVitae.last))
    end

    it 'creates a new resume' do
      expect do
        post curriculum_vitaes_path, params: resume_params
      end.to change(CurriculumVitae, :count)
    end

    it 'creates a new resume with minimal params' do
      expect do
        post curriculum_vitaes_path, params: { curriculum_vitae: { resume: { basics: { name: 'John Doe' } } } }
      end.to change(CurriculumVitae, :count)
    end

    it 'redirects to new resume for failure' do # rubocop:disable RSpec/ExampleLength,RSpec/MultipleExpectations
      new_cv = instance_double(CurriculumVitae, save: false,
                                                errors: instance_double(ActiveModel::Errors, full_messages: ['error']))
      allow(CurriculumVitae).to receive(:new).and_return(new_cv)
      allow(new_cv).to receive(:user=)

      post curriculum_vitaes_path, params: resume_params

      expect(response).to redirect_to(new_curriculum_vitae_path)
      expect(flash[:alert]).to eq('Invalid resume')
    end
  end

  describe 'PATCH /update/:id' do
    let(:cv) { create(:curriculum_vitae, user: user) }

    it 'redirects to' do
      patch curriculum_vitae_path(cv), params: resume_params

      expect(response).to redirect_to(curriculum_vitae_path(cv))
    end

    it 'redirects to edit resume for failure' do
      resume_params[:curriculum_vitae][:resume][:basics][:email] = 'invalid'

      patch curriculum_vitae_path(cv), params: resume_params

      expect(response).to redirect_to(edit_curriculum_vitae_path(cv))
    end

    it 'renders flash message on failure' do
      resume_params[:curriculum_vitae][:resume][:basics][:email] = 'invalid'

      patch curriculum_vitae_path(cv), params: resume_params

      expect(flash[:alert]).to eq('Invalid resume')
    end
  end

  describe 'DELETE /destroy' do
    before do
      create(:curriculum_vitae, user: user)
    end

    it 'redirects to settings' do
      delete '/curriculum_vitaes/destroy'
      expect(response).to redirect_to(settings_path)
    end

    it 'destroys the users cv' do
      expect do
        delete '/curriculum_vitaes/destroy'
      end.to change(CurriculumVitae, :count).by(-1)
    end

    it 'renders flash message' do
      delete '/curriculum_vitaes/destroy'

      expect(flash[:notice]).to eq('Deleted resume')
    end
  end
end
