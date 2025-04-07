require 'rails_helper'

RSpec.describe "Tasks", type: :request do
  describe "GET /index" do
    before do
      create(:task)
      create(:task, :aux)
      get tasks_path
    end

    it 'returns a list of tasks' do
      expect(json_response.count).to eq(2)
    end

    it 'returns a 200' do
      expect(response).to have_http_status(200)
    end
  end

  describe "GET /show" do
    before do
      task = create(:task, title: 'My task')
      get tasks_path(task.id)
    end

    it 'returns a body with the task' do
      expect(response.body).to include('My task')
    end

    it 'returns a 200' do
      expect(response).to have_http_status(200)
    end
  end

  describe "PATCH /update" do
    before do
      task = create(:task, title: 'Old title')
      patch task_path(task.id), params: { task: { title: 'New Title' } }
    end

    it 'returns a body with the task' do
      expect(response.body).to include('New Title')
    end

    it 'returns a 200' do
      expect(response).to have_http_status(200)
    end
  end

  describe "POST /create" do
    before do
      post tasks_path, params:
    end
    let(:title) { 'Other Task' }
    let(:description) { 'another description for a task' }
    let(:params) {
      {
        task: {
          title:,
          description:,
          complexity: 9,
          urgency: 7
        }
      }
    }

    it 'returns a body with the task title' do
      expect(response.body).to include(title)
    end
    it 'returns a body with the priotity' do
      expect(response.body).to include(((9 + 7) / 2).to_s)
    end

    it 'returns a 201' do
      expect(response).to have_http_status(201)
    end
  end

  describe "DELETE /destroy" do
    before do
      task = create(:task)
      delete task_path(task.id)
    end

    it 'returns a body with the priotity' do
      expect(Task.all.count).to eq(0)
    end

    it 'returns a 204' do
      expect(response).to have_http_status(204)
    end
  end
end
