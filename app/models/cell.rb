class Cell < ApplicationRecord
  enum :status, {
    open: 0,
    warning: 1,
    closed: 2
  }
end
