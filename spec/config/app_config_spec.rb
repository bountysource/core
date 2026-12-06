require 'json'

RSpec.describe 'app.json configuration' do
  it 'does not contain defunct Bountysource references' do
    config = JSON.parse(File.read('app.json'))
    expect(config['env']).not_to have_key('BOUNTYSOURCE_API_URL')
    expect(config['env']).not_to have_key('BOUNTYSOURCE_WWW_URL')
  end
end