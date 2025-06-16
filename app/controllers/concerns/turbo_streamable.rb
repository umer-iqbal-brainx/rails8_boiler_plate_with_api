module TurboStreamable
  extend ActiveSupport::Concern

  private
  def render_stream_with_flash(turbo_streams=[], close_modal = false)
    turbo_streams.prepend(turbo_stream.update('general_modal_close', partial: 'shared/close_modal')) if close_modal
    turbo_streams << turbo_stream.replace('flash', partial: 'shared/flash_messages')
    render turbo_stream: turbo_streams
  end
end