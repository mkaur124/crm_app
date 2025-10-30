ActiveAdmin.register Customer do
  # Allow permitted parameters for CRUD
  permit_params :full_name, :phone_number, :email, :notes, :image

  # Index page configuration
  index do
    selectable_column
    id_column
    column :full_name
    column :phone_number
    column :email
    column :notes
    column :image do |customer|
      if customer.image.attached?
        image_tag url_for(customer.image), size: "80x80"
      else
        "No Image"
      end
    end
    actions
  end

  # Filters for searching
  filter :full_name
  filter :email
  filter :phone_number
  filter :notes

  # Form for creating/editing customers
  form do |f|
    f.inputs do
      f.input :full_name
      f.input :phone_number
      f.input :email
      f.input :notes
      f.input :image, as: :file
    end
    f.actions
  end

  # Show page configuration
  show do
    attributes_table do
      row :full_name
      row :phone_number
      row :email
      row :notes
      row :image do |customer|
        if customer.image.attached?
          image_tag url_for(customer.image), size: "200x200"
        else
          "No Image"
        end

      end
      row :created_at
      row :updated_at
    end
  end
end
