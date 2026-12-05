module BreadcrumbsHelper
  def set_breadcrumbs(breadcrumbs)
    "<nav>
      <ol class='breadcrumb breadcrumb-arrows'>
          #{
      breadcrumbs.each_with_index.map do |item, index|
        name,url = item
        if index == breadcrumbs.length - 1
          "<li class='breadcrumb-item active'>#{name}</li>"
        elsif url.blank?
          "<li class='breadcrumb-item'>#{name}</li>"
        else
          "<li class='breadcrumb-item'>#{link_to name,url}</li>"
        end
      end.join("")
    }
      </ol>
    </nav>".html_safe
  end
end
