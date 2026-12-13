module Takarik
  module Views
    module ECRRenderer
      macro layouts(*layouts)
        def render_layout(layout : Symbol, content : String, locals : Hash(Symbol | String, ::JSON::Any) = {} of Symbol => ::JSON::Any)
          @content = content
          {% begin %}
            case layout
            {% for layout in layouts %}
            when {{layout}}
              ECR.render("./app/views/layouts/{{layout.id}}.ecr")
            {% end %}
            else
              raise "Unknown layout: #{layout}"
            end
          {% end %}
        end
      end
    end
  end
end
