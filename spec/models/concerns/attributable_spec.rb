require 'rails_helper'

describe Attributable do
  [CourseMaterial, Course].each do |klass|
    context "with #{klass}" do
      let(:record) { build(klass.model_name.singular.to_sym) }

      it 'defaults to no attribution' do
        expect(record.attribution).to be_nil
        expect(record).not_to be_attributed
        expect(record.attribution_text).to be_nil
      end

      it 'shows the AT&T attribution text' do
        record.attribution = 'att'
        expect(record).to be_provided_by_att
        expect(record).to be_attributed
        expect(record.attribution_text).to eq(I18n.t('home.att_course_attribution'))
      end

      it 'shows no attribution text for Apple' do
        record.attribution = 'apple'
        expect(record).to be_provided_by_apple
        expect(record).to be_attributed
        expect(record.attribution_text).to be_nil
      end

      it 'treats a blank attribution (the "None" select option) as nil' do
        record.attribution = ''
        expect(record.attribution).to be_nil
        expect(record).to be_valid
      end

      it 'is invalid with an unknown attribution' do
        record.attribution = 'acme'
        expect(record).not_to be_valid
        expect(record.errors[:attribution]).to be_present
      end
    end
  end
end
